Message-ID: <465F2750.5080104@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 21:51:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Change struct fw_cdev_iso_packet to not use bitfields.
References: <11806246034136-git-send-email-krh@redhat.com>
In-Reply-To: <11806246034136-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> The struct is part of the userspace interface and can not use
> bitfields.  This patch replaces the bitfields with a __u32 'control'
> word and provides access macros to set the bits.

Committed to linux1394-2.6.git, will submit to mainline soon.
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



