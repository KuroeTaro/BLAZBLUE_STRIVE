function insert_VFX_x(obj)
    local obj_VFX = {}
    obj_VFX["draw"] = netplay_behavior_fn({{"call",{"mem",{"mem",{"g","love"},"graphics"},"draw"},{{"n",1},{"n",2}}},{"mcall",{"mem",{"g","love"},"graphics"},"setColor",{{"n",1}}},{"set",{"self"},{"s","x"},{"n",1}}},obj_VFX)
    return obj_VFX
end
