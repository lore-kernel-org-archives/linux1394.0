Message-ID: <46406351.8050704@s5r6.in-berlin.de>
Date: Tue, 08 May 2007 13:47:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 01/10] Add CRC ITU-T v.41 algorithm.
References: <11785844193341-git-send-email-krh@redhat.com>
	<200705081022.18966.IvDoorn@gmail.com>
In-Reply-To: <200705081022.18966.IvDoorn@gmail.com>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ivo van Doorn <ivdoorn@gmail.com>
Cc: =?ISO-8859-15?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Ivo van Doorn wrote:
> On Tuesday 08 May 2007 02:33, Kristian Høgsberg wrote:
...
>>  lib/Kconfig     |    8 ++++++
>>  lib/Makefile    |    1 +
>>  lib/crc-itu-t.c |   69 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
> 
> This patch is missing the include/linux/crc-itu-t.h file,
> that file would be useful when you want to use the crc-itu-t library. ;)

I will pick it up from your posting, http://lkml.org/lkml/2006/6/12/137
-- 
Stefan Richter
-=====-=-=== -=-= -=---
http://arcgraph.de/sr/



