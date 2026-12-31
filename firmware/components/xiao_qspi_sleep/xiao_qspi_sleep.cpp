#include "xiao_qspi_sleep.h"

#include <cerrno>
#include <zephyr/device.h>
#include <zephyr/pm/device.h>

#include "esphome/core/log.h"

namespace esphome::xiao_qspi_sleep {

static constexpr char TAG[] = "xiao_qspi_sleep";
static const auto *const QSPI_FLASH = DEVICE_DT_GET(DT_NODELABEL(p25q16h));

void XiaoQspiSleep::setup() {
  const int result =
      device_is_ready(QSPI_FLASH) ? pm_device_action_run(QSPI_FLASH, PM_DEVICE_ACTION_SUSPEND) : -ENODEV;
  if (result != 0 && result != -EALREADY)
    ESP_LOGW(TAG, "Could not suspend external QSPI flash: %d", result);
}

}  // namespace esphome::xiao_qspi_sleep
