local function deck(e, transform2D, logicLocation, itemContainer)
    transform2D = transform2D or {}
    logicLocation = logicLocation or {}
    itemContainer = itemContainer or {}

    e:give("transform2D", transform2D.position, transform2D.pivot, transform2D.rotation, transform2D.scale)
     :give("logicLocation", logicLocation.zoneId, logicLocation.ownerId)
     :give("itemContainer", itemContainer.minSize, itemContainer.maxSize, itemContainer.defaultQuantity)

    return e
end

return deck