Message-ID: <41E0C340.9000802@comcast.net>
From: Kyle Davenport <kdavenpo@comcast.net>
MIME-Version: 1.0
Subject: capturing Motorola DCT-6200 cable box?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan  8 21:40:07 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kino-dev@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

I'm not the first to ask, but I was wondering what I could try to enable 
capturing the raw mpeg2 stream which the dct-6200 HD Digital Cable box 
sends over firewire.   I created a device, /dev/dv1394:

crw-rw-rw-  1 root root 171, 32 2005-01-08 15:28 /dev/dv1394

loaded raw1394,dv1394,ohci1394, and ieee1394 (kernel 2.6.5 on SuSE9.1)

When I connect the firewire cable I see this in syslog:
kernel: ieee1394: Node added: ID:BUS[0-02:1023]  GUID[000e5cfffed86e33]
/sbin/hotplug[6786]: /etc/hotplug/ieee1394.agent: line 22: VENDOR_ID: 
Bad invocation: $VENDOR_ID is not set
/etc/hotplug/ieee1394.agent[6787]: ... no drivers for IEEE1394 product 
0x000000/0x005068/0x010101

I tried a basic dvgrab too:
rom1394_1 warning: read failed: 0x0000fffff0000414
rom1394_1 error: invalid root directory length
Error: no camera exists

There is a hack for WinXP 
(http://www.avsforum.com/avs-vb/showthread.php?s=6d2638f798190aafd03cbff70f9be95a&threadid=403695&perpage=20&pagenumber=1)
which apparently works by faking a Panasonic D-VHS on the firewire bus)

OS/X works plug-and-play.




-- 
Kyle Davenport - unix sys admin consultant - Dallas TX





