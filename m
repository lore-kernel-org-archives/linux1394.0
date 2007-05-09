Message-ID: <46424467.6030205@s5r6.in-berlin.de>
Date: Thu, 10 May 2007 00:00:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 10/10] Provide module aliase for backwards compatibility.
References: <11785844193341-git-send-email-krh@redhat.com>
	<11785844243307-git-send-email-krh@redhat.com>
	<11785844252147-git-send-email-krh@redhat.com>
	<11785844253359-git-send-email-krh@redhat.com>
	<1178584426258-git-send-email-krh@redhat.com>
	<11785844273627-git-send-email-krh@redhat.com>
	<1178584427321-git-send-email-krh@redhat.com>
	<11785844281912-git-send-email-krh@redhat.com>
	<11785844292389-git-send-email-krh@redhat.com>
	<11785844291987-git-send-email-krh@redhat.com>
	<46422CF3.9070101@s5r6.in-berlin.de> <46423AEC.6040009@redhat.com>
In-Reply-To: <46423AEC.6040009@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, Olaf Hering <olh@suse.de>

Kristian Høgsberg wrote:
> Stefan Richter wrote:
>> Kristian Høgsberg wrote:
>>> This lets existing mkinitrd scripts pick up the new storage and ohci
>>> drivers without any changes.
>>
>> Are you sure?
> 
>> # modinfo fw-core fw-ohci fw-sbp2
>>
>> filename:       /lib/modules/2.6.21.1/kernel/drivers/firewire/fw-core.ko
>> author:         Kristian Hoegsberg <krh@bitplanet.net>
>> description:    Core IEEE1394 transaction logic
>> license:        GPL
>> vermagic:       2.6.21.1 SMP preempt mod_unload CORE2 4KSTACKS
>> depends:        crc-itu-t
> 
> The module alias statements are dependent on the old stack not being
> enabled - did you enable both stacks?

No, the old one was disabled, not built, not installed.  The aliases were
added to fw-ohci and fw-sbp2 as desired.
-- 
Stefan Richter
-=====-=-=== -=-= -=--=
http://arcgraph.de/sr/



