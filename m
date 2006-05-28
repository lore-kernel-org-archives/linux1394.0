From: Dan Dennedy <dan@dennedy.org>
Subject: Re: 1394 on radeon; driver doesn't work with udev
References: <c195ebf70605221505w108bda80l3fa4f73d2db7e6fc@mail.gmail.com>
In-Reply-To: <c195ebf70605221505w108bda80l3fa4f73d2db7e6fc@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200605281040.09749.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 28 10:41:01 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: sean darcy <seandarcy2@gmail.com>

On Monday 22 May 2006 15:05, sean darcy wrote:
> ieee1394: Host added: ID:BUS[0-00:1023]  GUID[0006bb0016051a55]
[...]
> udevtrigger --verbose | grep 1394
> /sys/bus/ieee1394/devices/0006bb0016051a55-0
> /sys/bus/ieee1394/devices/0006bb0016051a55
> /sys/bus/ieee1394/devices/fw-host0
> /sys/class/ieee1394/0006bb0016051a55-0
> /sys/class/ieee1394_node/0006bb0016051a55
> /sys/class/ieee1394_host/fw-host0
>
> but it generates no /dev entries for dv1394 or raw1394. 

The sysfs entries above only show a node for the 1394 controller. It appears 
as though you have not plugged in another device. raw1394 and dv1394 are only 
loaded when there is an AV/C device (DV camcorder being most popular) plugged 
in. Then, when the drivers load, sysfs contains the information for udev. 
Have you plugged in a camera or similar?



