import esphome.codegen as cg
import esphome.config_validation as cv
from esphome.components.zephyr import zephyr_add_prj_conf
from esphome.const import CONF_ID

DEPENDENCIES = ["nrf52"]

XiaoQspiSleep = cg.esphome_ns.namespace("xiao_qspi_sleep").class_(
    "XiaoQspiSleep", cg.Component
)

CONFIG_SCHEMA = cv.Schema(
    {
        cv.GenerateID(): cv.declare_id(XiaoQspiSleep),
    }
).extend(cv.COMPONENT_SCHEMA)


async def to_code(config):
    zephyr_add_prj_conf("PM_DEVICE", True)
    var = cg.new_Pvariable(config[CONF_ID])
    await cg.register_component(var, config)
