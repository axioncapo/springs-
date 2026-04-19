export type propertyMap<targetType> = {
    [keyof<targetType>]: index<targetType, keyof<targetType>>
}

return nil