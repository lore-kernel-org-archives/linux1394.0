Message-ID: <464229CC.4040101@s5r6.in-berlin.de>
Date: Wed, 09 May 2007 22:06:36 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 02/10] Use lib/ implementation of CRC ITU-T.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
In-Reply-To: <11785844243307-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> With the CRC ITU-T implementation available in lib/ we can use that instead.
> 
> This also fixes a bug in the topology map crc computation.
> 
> Signed-off-by: Kristian Hoegsberg <krh@redhat.com>
> ---
>  drivers/firewire/fw-card.c     |   35 ++++++++++++-----------------------
>  drivers/firewire/fw-topology.c |    5 ++---
>  drivers/firewire/fw-topology.h |    5 +++--
>  3 files changed, 17 insertions(+), 28 deletions(-)
[...]

I will add this hunk:

--- linux.orig/drivers/firewire/Kconfig
+++ linux/drivers/firewire/Kconfig
@@ -6,6 +6,7 @@ comment "An alternative FireWire stack i
 config FIREWIRE
 	tristate "IEEE 1394 (FireWire) support (JUJU alternative stack, experimental)"
 	depends on EXPERIMENTAL
+	select CRC_ITU_T
 	help
 	  IEEE 1394 describes a high performance serial bus, which is also
 	  known as FireWire(tm) or i.Link(tm) and is used for connecting all

-- 
Stefan Richter
-=====-=-=== -=-= -=--=
http://arcgraph.de/sr/



