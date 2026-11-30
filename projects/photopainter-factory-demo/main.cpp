#include <cstring>

#include "eh_agent.h"
#include "esp_err.h"
#include "ssid_manager.h"

extern "C" void photopainter_main(void);

extern "C" void app_main(void)
{
    ESP_ERROR_CHECK(eh_agent_start());

    eh_wifi_config_t networks[EH_WIFI_MAX] = {};
    int count = eh_wifi_list(networks, EH_WIFI_MAX);
    auto &store = SsidManager::GetInstance();
    for (int i = count - 1; i >= 0; --i) {
        if (networks[i].ssid[0] == '\0') {
            continue;
        }
        bool exists = false;
        for (const auto &entry : store.GetSsidList()) {
            if (entry.ssid == networks[i].ssid && entry.password == networks[i].password) {
                exists = true;
                break;
            }
        }
        if (!exists) {
            store.AddSsid(networks[i].ssid, networks[i].password);
        }
    }
    std::memset(networks, 0, sizeof(networks));

    photopainter_main();
}
