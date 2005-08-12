Message-ID: <42FCDE3F.4020601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com>	 <42FB8FD6.4000004@s5r6.in-berlin.de>	 <533df3cf05081112521e9006ad@mail.gmail.com>	 <200508112248.57281.matthias@php-site.de>	 <42FC60A3.6040906@informatik.uni-bremen.de>	 <42FC6928.4020907@s5r6.in-berlin.de> <533df3cf050812062137869694@mail.gmail.com>
In-Reply-To: <533df3cf050812062137869694@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 12 10:38:14 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Michal Porzuczek <mporzuczek@gmail.com>

Michal Porzuczek wrote:
> On 8/12/05, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>Arne Caspari wrote:
>>>He has a camera that captures >1000 FPS high resolution images ( 512x512
>>>or even 1024x1024 ) to internal memory. The images have to be fetched
>>>asynchronously.
> 
> The commands sent to/from the camera are sent asynchronously but the
> images that are fetched from the camera isosynchronously.
> 
>>Does the PC fetch them by read requests (and Michal has to implement a
>>tag handler that catches read responses from the camera)? Or does the
>>camera write to the PC's memory, similar to how SBP-2 works (and Michal
>>hast to implement an ARM tag handler that catches write requests to the
>>PC)? Well, I guess Michal might get answers to such questions from the
>>camera's manufacturer.
> 
> The images are of less importance right now, all I want to do right
> now is actually communicate with the camera, try to actually send a
> command to the camera and get a response from it. I attached the
> command list pdf, and a telegram header file for the Windows SDK,
> hopefully this will clear some things up.

Please do not post such big files on a mailinglist. It is by far to much 
volume. And the copyright notice in the document prohibits such 
distribution anyway.

Well, chapter 7 of the camera's spec pretty clearly states how it works. 
  "Command telegrams" are transported by write requests from the PC to 
the camera. "Response telegrams" are transported by write requests from 
the camera to the PC. Images are streamed isochronously from the camera 
to a programmable channel.

The response subaction of a write request from PC to camera (for a 
"command telegram") can probably be ignored, so you don't need to care 
about a tag handler. (The response subaction is not a "response 
telegram" or a "response" as per the camera's spec.)

But you need an ARM tag handler to get the contents of write requests 
from camera to PC ("response telegrams"). Addresses and ranges for the 
ARMapping are given in the spec.

Furthermore, the first command that you send has to be the init command 
in order to log in into the camera, as described in chapter 7 of the spec.

> What I'm trying to do so far
> is just to get the camera information. The weird thing is:
> 
> for the following code:
> quadlet_t test = 0x100110;
> raw1394_write(handle, raw1394_get_local_id(handle), 0xF8000000L, 4, &test);
> 
> dmesg shows me the following:
> ieee1394: send packet local: ffc0bd00 ffc00000 f8000000 00100110
> ieee1394: received packet: ffc0bd00 ffc00000 f8000000 00100110
> ieee1394: send packet local: ffc0bd20 ffc07000 00000000
> ieee1394: received packet: ffc0bd20 ffc07000 00000000
> 
> now I'm not sure why the address has been cut off for one

The address wasn't cut off.

destination ID = 0xffc0
transaction label = 47
retry code = retry_1
transaction code = quadlet write request
source ID = 0xffc0
destination offset = 0x0000f8000000
data = 0x00100110

> and secondly
> why does it send the secondary packet when it dosen't specify to?

Every transaction (but not streams) consist of a request subaction and a 
response subaction (again, these terms from IEEE 1394 mean different 
things than in the camera's spec). You sent a quadlet write request 
packet to the local node and received a write response packet 
(transaction code = 2) from the local node.

If you want to write to the camera you have of course to submit the 
camera's node ID instead of the local node's ID. If there are only two 
nodes on the bus (actually only two PHYs, i.e. raw1394_get_nodecount(h) 
== 2), then the camera's node ID = raw1394_get_local_id(h) ^ 1.
-- 
Stefan Richter
-=====-=-=-= =--- -==--
http://arcgraph.de/sr/



