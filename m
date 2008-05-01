Message-ID: <a44ae5cd0805010608n6c441082udd00c315e786de40@mail.gmail.com>
Date: Thu, 1 May 2008 09:08:18 -0400
From: "Miles Lane" <miles.lane@gmail.com>
Subject: Re: 2.6.25-git16 -- BUG: unable to handle kernel NULL pointer
	dereference at 00000000 -- IP: [<c02dd5d5>]
	fw_show_drv_device_ids+0xd9/0xee
In-Reply-To: <tkrat.39b6a8e0dced1929@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <a44ae5cd0804301729q77530ecerdbb65b4ed40eeba@mail.gmail.com>
	<tkrat.39b6a8e0dced1929@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian Hoegsberg <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hi Stefan.  Thanks for your patch.  It worked great.  Now I see this
in the logs:

ohci1394: fw-host0: SelfID received outside of bus reset sequence
IEEE 1394 device has ROM CRC error
IEEE 1394 device has ROM CRC error
Program usplash tried to access /dev/mem between 0->8000000.
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[00d0f54000000173]
ieee1394: Host added: ID:BUS[0-01:1023]  GUID[00e018000027d06c]
IEEE 1394 device has ROM CRC error
IEEE 1394 device has ROM CRC error
IEEE 1394 device has ROM CRC error
IEEE 1394 device has ROM CRC error
IEEE 1394 device has ROM CRC error

Also, "cat /sys/bus/ieee1394/drivers/raw1394/device_ids" no longer
causes an error.

Is it necessary for the code to spit out so many CRC errors for the
OrangeMicro iBot?  Also, are these errors indicating a significant
problem with the iBot?

Cheers,
     Miles



