#include "eh_agent.h"
#include "esp_err.h"
#include "ssid_manager.h"

extern "C" void waveshare_factory_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());

    // Keep XiaoZhi's own provisioning and station logic.
    eh_wifi_config_t networks[EH_WIFI_MAX];
    auto &ssids = SsidManager::GetInstance();
    for (int index = eh_wifi_list(networks, EH_WIFI_MAX) - 1; index >= 0; --index) {
        const auto &network = networks[index];
        bool exists = false;
        for (const auto &saved : ssids.GetSsidList()) {
            if (saved.ssid == network.ssid && saved.password == network.password) {
                exists = true;
                break;
            }
        }
        if (!exists) {
            ssids.AddSsid(network.ssid, network.password);
        }
    }

    waveshare_factory_main();
}
