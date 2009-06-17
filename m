Date: Wed, 17 Jun 2009 21:09:32 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch libraw1394-2] src/makefile.am expects FW_DIR to be set,
	but configure only sets it if given --with-fw-dir
In-Reply-To: <4A34D635.5010500@gmail.com>
Message-ID: <tkrat.7d87efa764890f9f@s5r6.in-berlin.de>
References: <4A34D635.5010500@gmail.com>
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED;
	BOUNDARY="18446744072245750272-719885386-1245265772=:4622"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Auty <mike.auty@gmail.com>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

--18446744072245750272-719885386-1245265772=:4622
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Disposition: INLINE

On 14 Jun, Mike Auty wrote:
> Hiya,
> 
> Here's a very small patch for the configure system of
> libraw1394-2.0.{0,1,2}.  At the moment, if configure is called without
> --with-fw-dir, then FW_DIR doesn't get specified.  The Makefile includes
> the line INCLUDES=-I$(FW_DIR) and so in the compilation we get a -I not
> followed by anything sensible.  That can cause compilation issues in
> certain circumstances (see Gentoo bug 272540), so this patch ensures
> that INCLUDES is only set if --with-fw-dir was specified.
> 
> Please let me know if there's any problems with the patch or if I've
> submitted it to the wrong place or in the wrong way.  Thanks...
> 
> Mike  5:)
> 
> [1] http://bugs.gentoo.org/272540

One or more lines in the diff are mistaken by spamassassin as
blacklisted URLs.  To increase the chances that your patch gets through
to Dan, I attach it compressed...
-- 
Stefan Richter
-=====-==--= -==- =---=
http://arcgraph.de/sr/

--18446744072245750272-719885386-1245265772=:4622
Content-Type: APPLICATION/X-GZIP; NAME=libraw1394-build-fix.patch.gz
Content-Transfer-Encoding: BASE64
Content-Disposition: ATTACHMENT; FILENAME=libraw1394-build-fix.patch.gz

H4sICMI9OUoAA3NyY19tYWtlZmlsZS5hbS1leHBlY3RzLUZXX0RJUi10by1i
ZS1zZXQsLWJ1dC1jb25maWd1cmUtb25seS1zZXRzLWl0LWlmLWdpdmVuLS0t
d2l0aC1mdy1kaXIucGF0Y2gAdVRtb9pIEP7c/RVzUaUkwjYYCDRcU0FDk3Ii
SQVE/UCRtZix2cbeRd51HK7qf79ZOzleTmfJsN55f56ZGXKDPZjm0gG/DX/l
EpqNxiX4fu/C77VaUGv4jQa7yVTagzvxhDDIzRY+pnT0OB37ccpF4oUq/cSm
+fInhqYH8w034RoSscx44bcu225zAToL6yl/wkgkZJoCvmxIWcPN92A4moBR
sETQaBxY5oa9C5WMRJxnCEomWyvQIAyICGLxjBJctxBm7UaFuxIZY18xw1MN
HJ4xI+2UJwlUWUQqA7NG2DnUW20wBRWx/Qy9hver4fhO87cHMDClTapSlJQR
Rd2ZCw0huccV2AwUJXuQi2Mt5VtZK4VanhqI0YCmgkUkcEUBZuT97hUNEDJM
8hVqZmMmQiKM7q/Hj8Mv0yt39P6scnUOXK5AK9J+rSfdiIQboSQUWAbg4I5A
KsMilSSqoAyXW7LamrWQMUEotVgS+DY6N1SEpDfXh66E1jkS1JKFmBlOwUKR
hXmqDZchCc40ItwSKooIy2NodpsX7ca5YzOjOPoVdYpFWNmKKNJbNRa6NzYt
pge4QcH1HkSMfUuQU3IJ6aYIT1IV1oZKr5iWW9hkiupJdUlECUoVnBgnzdHp
MzKdL1NhDEFBzWNUqVRkiuDYJDzEUlXu3RZ8W+Ejn7TnURZl08NF75yxub+A
tTGbXr1OlWsvLlHwVBbXKxSoEVy2EpGtLKZ4vP5v13g8hOXBJxNyhS/wYXkZ
fUD0vFaXJq/dBJq3TrttXR3Zs1qtduyj3we3deF0oEa/XaBPKvwPMKgNuH/D
yXuLTBAVAQF8An+WrcmAnqqnrg4VSsngOpg+fp7O3tqOQSRYbXAXXD/cD0ez
0cP9YHw2/z6afQ0qjYUD8/8LuSBzZl0OJreBtTmzZOOzCNHdZNT9Lw6Dd3PY
b4V96dXH6v8TwLfyQFNL+WRY0AuVKpQzJHlqu3OFEc8TAydRcXLuLZxDOuwO
utvbQcvjm1dSeKe5ivyG53UvEduN7iEpxzYVL8e3lpoOcVLrOL5vmaFlE4xn
49HnyWAyomG42luQXsItULuLIOHBeHgzHtxaRZe2mqbpdIWMFPQTE6T8p8r6
PXvMCAUrrL54jH1yVaM+2OOI7WaQvO12CqthopHVdlK6kYTZf7OZPjxOrkt7
gB9EGu196YWw9/xg7B8MP4zUTwYAAA==

--18446744072245750272-719885386-1245265772=:4622--



