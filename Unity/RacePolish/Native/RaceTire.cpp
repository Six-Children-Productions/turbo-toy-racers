// Windows standalone only. Unity calls all exports on its main thread.
// DirectComposition animates the game window even during synchronous scene setup.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <d3d11.h>
#include <dcomp.h>
#include <wrl/client.h>
#include <algorithm>
#include <cmath>
#include <initializer_list>
#include <memory>
#include <new>

namespace {
using Microsoft::WRL::ComPtr;

struct Layer {
    ComPtr<ID3D11Device> graphics;
    ComPtr<IDCompositionDevice> compositor;
    ComPtr<IDCompositionTarget> target;
    ComPtr<IDCompositionVisual> car;
    float progress = 0;
};

// No COM destructors under the DLL loader lock. Hide releases the entire layer.
Layer* current = nullptr;

bool IsGameWindow(HWND window)
{
    DWORD process = 0;
    wchar_t name[64] = {};
    return window && GetWindowThreadProcessId(window, &process) &&
           process == GetCurrentProcessId() &&
           GetClassNameW(window, name, ARRAYSIZE(name)) &&
           lstrcmpW(name, L"UnityWndClass") == 0;
}

BOOL CALLBACK FindGameWindow(HWND window, LPARAM data)
{
    if (!IsGameWindow(window)) return TRUE;
    *reinterpret_cast<HWND*>(data) = window;
    return FALSE;
}

HWND GameWindow()
{
    HWND window = GetActiveWindow();
    if (IsGameWindow(window)) return window;
    // Hidden and unfocused players can have no active window.
    window = nullptr;
    EnumThreadWindows(GetCurrentThreadId(), FindGameWindow, reinterpret_cast<LPARAM>(&window));
    if (!window) EnumWindows(FindGameWindow, reinterpret_cast<LPARAM>(&window));
    return window;
}

#define CHECK_HR(call) do { const HRESULT result = (call); if (FAILED(result)) return result; } while (0)

HRESULT WriteSurface(IDCompositionSurface* surface, ID3D11DeviceContext* context,
                     const void* pixels, UINT width, UINT height)
{
    ComPtr<IDXGISurface> update;
    POINT origin = {};
    CHECK_HR(surface->BeginDraw(nullptr, IID_PPV_ARGS(update.GetAddressOf()), &origin));
    // DirectComposition may allocate a subrectangle of a larger texture.
    ComPtr<ID3D11Texture2D> texture;
    HRESULT hr = update.As(&texture);
    if (SUCCEEDED(hr)) {
        const UINT x = static_cast<UINT>(origin.x);
        const UINT y = static_cast<UINT>(origin.y);
        const D3D11_BOX box = { x, y, 0, x + width, y + height, 1 };
        context->UpdateSubresource(texture.Get(), 0, &box, pixels, width * 4, 0);
        context->Flush();
    }
    texture.Reset();
    update.Reset();
    const HRESULT end = surface->EndDraw();
    return FAILED(hr) ? hr : end;
}

HRESULT Upload(IDCompositionSurface* surface, ID3D11DeviceContext* context,
               const BYTE* rgba, UINT size)
{
    std::unique_ptr<BYTE[]> bgra(new (std::nothrow) BYTE[size * size * 4]);
    if (!bgra) return E_OUTOFMEMORY;
    // Unity supplies straight-alpha RGBA with row zero at the bottom.
    for (UINT y = 0; y < size; ++y) {
        const BYTE* src = rgba + (size - y - 1) * size * 4;
        BYTE* dst = bgra.get() + y * size * 4;
        for (UINT x = 0; x < size; ++x, src += 4, dst += 4) {
            const unsigned alpha = src[3];
            dst[0] = static_cast<BYTE>((src[2] * alpha + 127) / 255);
            dst[1] = static_cast<BYTE>((src[1] * alpha + 127) / 255);
            dst[2] = static_cast<BYTE>((src[0] * alpha + 127) / 255);
            dst[3] = src[3];
        }
    }
    return WriteSurface(surface, context, bgra.get(), size, size);
}

// The art below uses the same 1080-reference coordinates as RaceLoadingScreen.
// Both sprites are uploaded once per show. The tire keeps spinning independently
// whenever the loader has no new milestones to report.
constexpr int samples = 2;
constexpr int laneWidth = 608, laneHeight = 14;
constexpr int carWidth = 68, carHeight = 32;
constexpr int finish = 602; // contact point of the front bumper with the flag
constexpr int travel = 528;
constexpr float deckY = 287.4f; // relative to wheel center, positive down

float CarX(float progress)
{
    return samples * (finish - carWidth - travel + travel * progress);
}

// Small, opaque shapes on transparent premultiplied BGRA. Supersampling keeps
// the silhouette and wheel cutouts readable without a font or another decoder.
struct Sprite {
    const int width, height;
    std::unique_ptr<DWORD[]> pixels;

    Sprite(int w, int h) : width(w * samples), height(h * samples),
        pixels(new (std::nothrow) DWORD[width * height]()) {}

    void Span(int y, float left, float right, DWORD color)
    {
        int x0 = std::max(0, static_cast<int>(left * samples + .5f));
        int x1 = std::min(width, static_cast<int>(right * samples + .5f));
        if (x0 < x1)
            std::fill_n(pixels.get() + width * y + x0, x1 - x0, color | 0xff000000u);
    }

    void Rect(int x, int y, int w, int h, DWORD color)
    {
        for (int row = std::max(0, y * samples); row < std::min(height, (y + h) * samples); ++row)
            Span(row, static_cast<float>(x), static_cast<float>(x + w), color);
    }

    // Each horizontal scan of these silhouettes crosses just one solid span.
    void Shape(DWORD color, std::initializer_list<POINT> points)
    {
        for (int row = 0; row < height; ++row) {
            const float y = (row + .5f) / samples;
            float left = static_cast<float>(width), right = 0;
            POINT a = *(points.end() - 1);
            for (POINT b : points) {
                if ((a.y > y) != (b.y > y)) {
                    const float x = a.x + (y - a.y) * (b.x - a.x) / (b.y - a.y);
                    left = std::min(left, x);
                    right = std::max(right, x);
                }
                a = b;
            }
            if (left < right) Span(row, left, right, color);
        }
    }

    void Disc(int cx, int cy, float radius, DWORD color)
    {
        for (int row = 0; row < height; ++row) {
            const float dy = (row + .5f) / samples - cy;
            if (std::abs(dy) >= radius) continue;
            const float dx = std::sqrt(radius * radius - dy * dy);
            Span(row, cx - dx, cx + dx, color);
        }
    }
};

void PaintLane(Sprite& lane)
{
    // Road surface, cool edge lights and short center markings.
    lane.Rect(0, 32, laneWidth, laneHeight, 0x041329);
    lane.Rect(1, 32, finish - 1, 2, 0x7defff);
    lane.Rect(2, 35, laneWidth - 4, 7, 0x16406a);
    lane.Rect(2, 42, laneWidth - 4, 2, 0x168cc4);
    for (int x = 53; x < 582; x += 24)
        lane.Rect(x, 38, 13, 2, 0xa3dcf8);
    // Three launch stripes echo the red/orange bars on the loading wordmark.
    for (int i = 0; i < 3; ++i) {
        const int x = 5 + 10 * i;
        lane.Shape(i == 0 ? 0xff4430 : i == 1 ? 0xff9520 : 0xffdd43,
                   {{x+4,33},{x+10,33},{x+6,44},{x,44}});
    }
    lane.Rect(39, 33, 2, 11, 0xf1fbff);
    // The checkered flag is wholly beyond the car until its last milestone.
    lane.Rect(finish, 4, 4, 40, 0x07142c);
    lane.Rect(finish+1, 4, 2, 40, 0xdffaff);
    lane.Rect(finish+3, 3, 26, 18, 0x06152b);
    for (int row = 0; row < 4; ++row)
        for (int col = 0; col < 6; ++col)
            if ((row + col) % 2 == 0)
                lane.Rect(finish + 4 + col * 4, 4 + row * 4, 4, 4, 0xf7fcff);
}

void PaintCar(Sprite& car)
{
    // Red sprint coupe with a high rear wing, shaded glass and twin bright rims.
    constexpr DWORD ink = 0x061024;
    car.Shape(ink, {{0,4},{16,4},{15,9},{10,9},{11,15},{6,15},{4,9},{0,9}});
    car.Rect(1, 5, 13, 2, 0xff4436);
    car.Shape(ink, {{2,12},{13,10},{22,3},{27,1},{38,1},{51,10},{62,13},
                    {67,18},{68,26},{4,27},{1,23}});
    car.Shape(0xa40f29, {{3,14},{16,10},{25,4},{38,4},{52,12},{64,16},{66,24},{4,24}});
    car.Shape(0xf52c2e, {{3,13},{15,11},{24,4},{28,3},{38,3},{51,12},
                         {61,14},{65,18},{39,18},{31,22},{5,20}});
    car.Shape(0xff8360, {{3,13},{17,11},{45,11},{60,14},{26,14},{19,13}});
    car.Shape(ink, {{17,12},{26,4},{38,4},{50,12}});
    car.Shape(0x3fbbe6, {{21,11},{27,5},{30,5},{30,11}});
    car.Shape(0x5ddcff, {{33,5},{37,5},{46,11},{33,11}});
    car.Shape(0xe3fcff, {{33,5},{37,5},{41,8},{33,7}});
    car.Shape(0xfff9dd, {{28,15},{42,15},{33,21},{27,21},{35,17},{27,17}});
    car.Shape(0xffc330, {{57,15},{63,16},{66,20},{61,20}});
    car.Rect(62, 17, 3, 2, 0xffffed);
    car.Rect(3, 15, 5, 3, 0xff9245);
    car.Rect(25, 24, 19, 1, 0xff6630);
    for (int x : {16, 53}) {
        car.Disc(x, 24, 8, ink);
        car.Disc(x, 24, 7, 0x263a54);
        car.Disc(x, 24, 5, 0xe8f8ff);
        car.Disc(x, 24, 3.5f, 0x36648c);
        car.Disc(x, 24, 1.5f, 0xfaffff);
    }
}

HRESULT MakeSprite(IDCompositionDevice* device, ID3D11DeviceContext* context,
                   const Sprite& image, IDCompositionVisual** visual)
{
    ComPtr<IDCompositionSurface> surface;
    CHECK_HR(device->CreateSurface(image.width, image.height, DXGI_FORMAT_B8G8R8A8_UNORM,
                                   DXGI_ALPHA_MODE_PREMULTIPLIED, &surface));
    CHECK_HR(WriteSurface(surface.Get(), context, image.pixels.get(), image.width, image.height));
    CHECK_HR(device->CreateVisual(visual));
    CHECK_HR((*visual)->SetContent(surface.Get()));
    return (*visual)->SetBitmapInterpolationMode(DCOMPOSITION_BITMAP_INTERPOLATION_MODE_LINEAR);
}

HRESULT AddCourse(Layer& layer, ID3D11DeviceContext* context, IDCompositionVisual* root, UINT size)
{
    Sprite lane(laneWidth + 24, carHeight + laneHeight), car(carWidth, carHeight);
    if (!lane.pixels || !car.pixels) return E_OUTOFMEMORY;
    PaintLane(lane);
    PaintCar(car);
    auto* device = layer.compositor.Get();
    ComPtr<IDCompositionVisual> course;
    CHECK_HR(MakeSprite(device, context, lane, course.GetAddressOf()));
    CHECK_HR(MakeSprite(device, context, car, layer.car.GetAddressOf()));
    const float unit = size / 490.0f;
    const D2D_MATRIX_3X2_F transform = {
        unit / samples, 0, 0, unit / samples,
        size * .5f - laneWidth * .5f * unit, size * .5f + (deckY - carHeight) * unit
    };
    CHECK_HR(course->SetTransform(transform));
    CHECK_HR(layer.car->SetOffsetX(CarX(0)));
    CHECK_HR(course->AddVisual(layer.car.Get(), TRUE, nullptr));
    CHECK_HR(root->AddVisual(course.Get(), TRUE, nullptr));
    return layer.graphics->GetDeviceRemovedReason();
}

HRESULT Show(Layer& layer, const BYTE* rgba, UINT size, float centerX, float centerY,
             float diameter, float angle, float speed)
{
    HWND window = GameWindow();
    RECT client = {};
    if (!window || !GetClientRect(window, &client) || client.right <= 0 || client.bottom <= 0)
        return HRESULT_FROM_WIN32(ERROR_INVALID_WINDOW_HANDLE);

    ComPtr<ID3D11DeviceContext> context;
    auto create = [&](D3D_DRIVER_TYPE driver) {
        return D3D11CreateDevice(nullptr, driver, nullptr, D3D11_CREATE_DEVICE_BGRA_SUPPORT,
                                 nullptr, 0, D3D11_SDK_VERSION, &layer.graphics, nullptr, &context);
    };
    if (FAILED(create(D3D_DRIVER_TYPE_HARDWARE))) CHECK_HR(create(D3D_DRIVER_TYPE_WARP));
    ComPtr<IDXGIDevice> dxgi;
    CHECK_HR(layer.graphics.As(&dxgi));
    CHECK_HR(DCompositionCreateDevice(dxgi.Get(), IID_PPV_ARGS(layer.compositor.GetAddressOf())));
    auto* device = layer.compositor.Get();
    // TRUE places the visual above child content inside the game's client area.
    CHECK_HR(device->CreateTargetForHwnd(window, TRUE, &layer.target));
    ComPtr<IDCompositionSurface> surface;
    CHECK_HR(device->CreateSurface(size, size, DXGI_FORMAT_B8G8R8A8_UNORM,
                                   DXGI_ALPHA_MODE_PREMULTIPLIED, &surface));
    CHECK_HR(Upload(surface.Get(), context.Get(), rgba, size));
    CHECK_HR(layer.graphics->GetDeviceRemovedReason());

    // Rotate about the image center in image space. The outer visual maps the
    // square into client coordinates without stretching it on wide screens.
    ComPtr<IDCompositionAnimation> spin;
    ComPtr<IDCompositionRotateTransform> rotation;
    const double period = 360.0 / std::abs(speed);
    CHECK_HR(device->CreateAnimation(&spin));
    CHECK_HR(spin->AddCubic(0, angle, speed, 0, 0));
    CHECK_HR(spin->AddRepeat(period, period));
    CHECK_HR(device->CreateRotateTransform(&rotation));
    CHECK_HR(rotation->SetCenterX(size * 0.5f));
    CHECK_HR(rotation->SetCenterY(size * 0.5f));
    CHECK_HR(rotation->SetAngle(spin.Get()));
    ComPtr<IDCompositionVisual> tire, root;
    CHECK_HR(device->CreateVisual(&tire));
    CHECK_HR(tire->SetContent(surface.Get()));
    CHECK_HR(tire->SetBitmapInterpolationMode(DCOMPOSITION_BITMAP_INTERPOLATION_MODE_LINEAR));
    CHECK_HR(tire->SetTransform(rotation.Get()));
    const float pixels = diameter * std::min(client.right, client.bottom);
    const float scale = pixels / size;
    const D2D_MATRIX_3X2_F placement = {
        scale, 0, 0, scale, centerX * client.right - pixels * 0.5f, centerY * client.bottom - pixels * 0.5f
    };
    CHECK_HR(device->CreateVisual(&root));
    CHECK_HR(root->SetTransform(placement));
    CHECK_HR(root->AddVisual(tire.Get(), TRUE, nullptr));
    CHECK_HR(AddCourse(layer, context.Get(), root.Get(), size));
    CHECK_HR(layer.target->SetRoot(root.Get()));
    return device->Commit();
}
} // namespace

extern "C" __declspec(dllexport) void TTRHideTire() noexcept
{
    std::unique_ptr<Layer> layer(current);
    current = nullptr;
    if (!layer) return;
    layer->target->SetRoot(nullptr);
    layer->compositor->Commit();
}

extern "C" __declspec(dllexport) int TTRShowTire(const unsigned char* rgba, int size,
    float centerX, float centerY, float diameter, float angleDegrees, float degreesPerSecond) noexcept
{
    TTRHideTire();
    if (!rgba || size < 1 || size > 4096 ||
        !(centerX >= 0 && centerX <= 1 && centerY >= 0 && centerY <= 1) ||
        !(diameter > 0 && diameter <= 1) || !std::isfinite(angleDegrees) ||
        !std::isfinite(degreesPerSecond) || degreesPerSecond == 0)
        return E_INVALIDARG;
    std::unique_ptr<Layer> layer(new (std::nothrow) Layer);
    if (!layer) return E_OUTOFMEMORY;
    const HRESULT hr = Show(*layer, rgba, static_cast<UINT>(size), centerX, centerY, diameter,
                            angleDegrees, degreesPerSecond);
    if (FAILED(hr)) return hr;
    current = layer.release();
    return S_OK;
}

extern "C" __declspec(dllexport) void TTRSetProgress(float progress) noexcept
{
    // Ignore invalid or stale callbacks. A fresh show resets progress to zero.
    if (!current || !(progress > current->progress && progress <= 1.0f)) return;
    if (SUCCEEDED(current->car->SetOffsetX(CarX(progress))) &&
        SUCCEEDED(current->compositor->Commit()))
        current->progress = progress;
}
