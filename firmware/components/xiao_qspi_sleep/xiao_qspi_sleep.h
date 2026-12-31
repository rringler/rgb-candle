#pragma once

#include "esphome/core/component.h"

namespace esphome::xiao_qspi_sleep {

class XiaoQspiSleep final : public Component {
 public:
  float get_setup_priority() const override { return setup_priority::LATE; }
  void setup() override;
};

}  // namespace esphome::xiao_qspi_sleep
