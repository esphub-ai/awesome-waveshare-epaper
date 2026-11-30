#include "eh_agent.h"
#include "esp_err.h"

extern "C" void waveshare_factory_main();

extern "C" void app_main()
{
    ESP_ERROR_CHECK(eh_agent_start());
    ESP_ERROR_CHECK(eh_manage_wifi());
    waveshare_factory_main();
}
