Subject: Re: Programming using the firewire interface
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3EA46823.3030408@okstate.edu>
References: <3EA0D92C.1050800@okstate.edu> <1050749731.407.2.camel@hobbes>
	 <3EA46823.3030408@okstate.edu>
Message-Id: <1050955957.12519.35.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 21 13:14:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jose Sanchez <joseos@okstate.edu>
Cc: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Maas <dmaas@maasdigital.com>

On Mon, 2003-04-21 at 17:52, Jose Sanchez wrote:
> Hi, as I told you before I was able finally to make the programs run, 
> but I can't any image in my computer.  I tried running in GNOME and in 
> KDE and I have no images neither with the examples problems netheir with 
> the program Coriander...
> 
> The problems is that I don't see any error message in the shell window.
> 
It is because it is waiting for isochronous video data that never
arrives. Ideally, a program would wait for some time, and if no data
arrives, then generate an error, but that is not the case at the moment
for libdc1394. 
Anyways, why aren't you receiving data? Because the camera was not told
to start transmitting. The command to issue that is built into the
libdc1394 examples, and there are buttons in the Coriander UI. Another
reason, more likely, is that the root 1394 node is not cycle master
capable. Try loading the ohci1394 module with "attempt_root=1" at the
end. You can use gscanbus to view the bus topology and issue bus resets
until you see your linux box or other cycle master capable (CMC) device
of becoming root. /proc/bus/ieee1394/devices tells you if a certain node
is CMC.






