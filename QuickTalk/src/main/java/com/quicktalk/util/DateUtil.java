package com.quicktalk.util;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class DateUtil {

    public static String format(LocalDateTime time) {

        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("hh:mm a");

        return time.format(formatter);
    }

}