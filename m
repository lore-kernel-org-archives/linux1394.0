Subject: Re: linux1394 patches merged
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41B94A27.2010801@informatik.uni-bremen.de>
References: <1102556231.3714.14.camel@kino.dennedy.org>
	 <41B94A27.2010801@informatik.uni-bremen.de>
Message-Id: <1102878505.13515.24.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 12 11:16:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-12-10 at 08:03 +0100, Arne Caspari wrote:
> There is an issue with the recent hotplug patches ( and not only the 
> recent ones ) which define hotplug matches for devices. The problem is 
> that "raw1394" and "video1394" define matches for devices ( in my case 
> the IIDC-1394 cameras; spec_id = 0xa02d, version = 0x100|0x102|0x103 ) 
> to get loaded by the hotplug scripts. As far as I can see, defining such 
> a match causes the first driver loaded to get the device object for the 
> matched device. Subsequent matches do not get a device object.
> 
> Since neither "raw1394" nor "video1394" are drivers specific to the 
> devices they define matches for, no other ( specialized ) driver can 
> ever get a device object.

I am still learning about the new linux driver model, but I am sure
there  are solutions. The linux/Documentation/driver-model/interface.txt
describes something called device_interface, which actually does not
appear to exist, but class_interface does seem to exist. Basically, a
device or device class can have multiple interfaces. SCSI, for example,
registers a device as sd, sr, or st, but registers sg as an interface. I
am looking to see how we can specify raw1394 as either the driver for
the ieee1394 module or a class interface that gets applied to all nodes.
For IIDC, I will see if I can register video1394 as a class interface.

> I am developing a v4l2 driver for the IIDC 
> cameras which is based on the "video-2-1394" driver which again is 
> designed around the device object and the callbacks of the ieee1394 bus 
> driver. 

What are you using for isochronous comms? Are you access the DMA
contexts directly, which is something we are trying to avoid now, or
making use of the highlevel iso API?





