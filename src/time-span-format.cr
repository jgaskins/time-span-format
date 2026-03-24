module Time::Span::Format
  VERSION = "0.1.0"
end

struct Time::Span
  include Format

  def to_s(format : String) : String
    String.build format.bytesize do |io|
      to_s format, io
    end
  end

  def to_s(format : String, io : IO) : Nil
    i = 0
    while i < format.size
      if format[i] == '%'
        i += 1
        # Parse optional zero-pad width: %0<width>
        pad_width = 0
        if format[i]? == '0'
          i += 1
          while i < format.size && format[i].ascii_number?
            pad_width = pad_width * 10 + (format[i] - '0')
            i += 1
          end
        end

        case format[i]
        when 'd'
          write_padded io, days, pad_width
        when 'h'
          write_padded io, hours, pad_width
        when 'm'
          write_padded io, minutes, pad_width
        when 's'
          write_padded io, seconds, pad_width
        when 'N'
          # %0<n>N — sub-second with zero-padding preserved
          write_subsecond io, nanoseconds, pad_width, pad: true
        when '1'..'9' # 0 is already handled as a special case above
          n = format[i] - '0'
          i += 1
          if format[i] == 'N'
            # %<n>N — sub-second with trailing zeros stripped
            write_subsecond io, nanoseconds, n, pad: false
          end
        else
          io << '%'
          io << format[i] if format[i]?
        end
      else
        io << format[i]
      end
      i += 1
    end
  end

  private def write_subsecond(io : IO, nanoseconds : Int, precision : Int, pad : Bool)
    divisor = 10 ** (9 - precision)
    value = nanoseconds // divisor
    remainder = nanoseconds % divisor
    if remainder * 2 >= divisor
      value += 1
    end
    unless pad
      # Strip trailing zeros
      while value > 0 && value % 10 == 0
        value //= 10
      end
    end
    if pad
      write_padded io, value, precision
    else
      io << value
    end
  end

  private def write_padded(io : IO, value : Int, width : Int)
    digits = 1
    v = value.abs
    while v >= 10
      digits += 1
      v //= 10
    end
    (width - digits).times { io << '0' }
    io << value
  end
end
