module FlashHelper
    def flash_class(level)
        case level
        when 'notice' then "success"
        when 'alert' then "danger"
        end
    end
    
end