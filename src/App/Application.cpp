#include "Application.hpp"
#include "App/Archives/ArchiveLoader.hpp"
#include "App/Archives/ArchiveWatcher.hpp"
#include "App/Archives/ResourceLogger.hpp"
#include "App/Environment.hpp"
#include "App/Scripts/ObjectRegistry.hpp"
#include "App/Scripts/ScriptLoader.hpp"
#include "App/Scripts/ScriptLogger.hpp"
#include "App/Scripts/ScriptReporter.hpp"
#include "App/Scripts/ScriptWatcher.hpp"
#include "App/Shared/ResourcePathRegistry.hpp"
#include "App/Tweaks/TweakLoader.hpp"
#include "App/Tweaks/TweakWatcher.hpp"
#if !defined(RHT_BUILD04_LITE)
#include "App/UI/InkWidgetCollector.hpp"
#endif
#include "App/World/WorldNodeRegistry.hpp"
#include "Core/Facades/Log.hpp"
#include "Core/Foundation/RuntimeProvider.hpp"
#include "Support/MinHook/MinHookProvider.hpp"
#include "Support/RED4ext/RED4extProvider.hpp"
#include "Support/RedLib/RedLibProvider.hpp"
#include "Support/Spdlog/SpdlogProvider.hpp"

App::Application::Application(HMODULE aHandle, const RED4ext::v1::Sdk* aSdk)
{
    Register<Core::RuntimeProvider>(aHandle)->SetBaseImagePathDepth(2);

    Register<Support::MinHookProvider>();
    Register<Support::SpdlogProvider>()
        ->AppendTimestampToLogName()
        ->CreateRecentLogSymlink()
        ->ToggleDebugOutput(true);
    Register<Support::RED4extProvider>(aHandle, aSdk)
        ->EnableAddressLibrary();
    Register<Support::RedLibProvider>();

    Register<App::ArchiveLoader>();
    Register<App::ArchiveWatcher>(Env::ArchiveHotDir());
    Register<App::ResourceLogger>();

    Register<App::ScriptLoader>(Env::ScriptSourceDir(), Env::ScriptBlobPath());
    Register<App::ScriptWatcher>(Env::ScriptHotFile());
    Register<App::ScriptLogger>();
    Register<App::ScriptReporter>();
    Register<App::ObjectRegistry>();

    Register<App::TweakLoader>(Env::TweakSourceDir());
    Register<App::TweakWatcher>(Env::TweakHotFile());

    Register<App::ResourcePathRegistry>(Env::KnownHashesPath());
    Register<App::WorldNodeRegistry>();
#if defined(RHT_BUILD04_LITE)
    Core::Log::Info("[Build04Lite] feature=ArchiveLoader status=enabled");
    Core::Log::Info("[Build04Lite] feature=ArchiveWatcher status=enabled");
    Core::Log::Info("[Build04Lite] feature=ResourceLogger status=enabled");
    Core::Log::Info("[Build04Lite] feature=ScriptLoader status=enabled");
    Core::Log::Info("[Build04Lite] feature=ScriptWatcher status=enabled");
    Core::Log::Info("[Build04Lite] feature=ScriptLogger status=enabled");
    Core::Log::Info("[Build04Lite] feature=ScriptReporter status=enabled");
    Core::Log::Info("[Build04Lite] feature=ObjectRegistry status=enabled");
    Core::Log::Info("[Build04Lite] feature=TweakLoader status=enabled");
    Core::Log::Info("[Build04Lite] feature=TweakWatcher status=enabled");
    Core::Log::Info("[Build04Lite] feature=ResourcePathRegistry status=enabled");
    Core::Log::Info("[Build04Lite] feature=WorldNodeRegistry status=enabled");
    Core::Log::Info("[Build04Lite] feature=WorldInspector status=enabled detail=GamePhysics StaticBounds NPCEntityTargeting");
    Core::Log::Info("[Build04Lite] feature=InkWidgetCollector status=disabled reason=2.51 address IDs unresolved");
    Core::Log::Info("[Build04Lite] feature=InkInspector status=disabled reason=collector unavailable");
    Core::Log::Info("[Build04Lite] feature=WidgetPicker status=disabled reason=InkInspector unavailable");
    Core::Log::Info("[Build04Lite] feature=PointerOverride status=disabled reason=InkWidgetCollector excluded");
#else
    Register<App::InkWidgetCollector>();
#endif
}
