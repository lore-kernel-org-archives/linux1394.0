Message-ID: <42FB8FD6.4000004@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Some Questions about Libraw1394 Please Help
References: <533df3cf050809064860636df9@mail.gmail.com>	 <42F9FE75.70409@s5r6.in-berlin.de> <533df3cf05081013492a30a6bd@mail.gmail.com>
In-Reply-To: <533df3cf05081013492a30a6bd@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 11 10:52:38 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Michal Porzuczek <mporzuczek@gmail.com>

Michal Porzuczek wrote:
> Sorry I didn't get the reply, not sure why.

Perhaps because you were not subscribed. I did not set Cc to you.

> I looked at the camera and I got the following information:
> 
> #define IEEE1394_MasterResponseAddress  0xF8000000L
> 
>   // this is the FireWire address space for the master (PC / driver) to get   //
>   // and detect response telegrams.   -> cameras write telegrams to address:  //
>   //           0xFFFF_0000_0000 + <IEEE1394_MasterResponseAddress>            //
> 
> #define IEEE1394_CameraCommandAddress   0xFA000000L
> 
>   // this is the FireWire address space for the client (pco.camera) to get and //
>   // detect command telegrams.   -> master (PC) write telegrams to address:    //
>   //          0xFFFF_0000_0000 + <IEEE1394_CameraCommandAddress>         
> 
> now I'm just wondering cause I'm not getting any response what is
> wrong with this snippet of code:
> 
> quadlet_t command = 0x10011000;
> raw1394_write(handle, raw1394_get_local_id(handle),0xFA000000L ,4,&command)
> command = 0x05160000;
> raw1394_write(handle, raw1394_get_local_id(handle),0xFA000000L ,4,&command));
> raw1394_loop_iterate(handle);
> 
> What I'm trying to do is send 10011000516 to the camera and as a
> result I should get 10019000170100011110####################00116 as a
> response

It appears that "response telegrams" (a term from your camera's protocol 
spec) are something different from "response subactions"/ "response 
packets" (terms from IEEE 1394).

A "command telegram" is obviously a write transaction from the PC to the 
camera's CSR space. (CSR = Command and Status Registers, ISO/IEC 13213 = 
ANSI/IEEE 1212.) The PC sends a write request which contains the command 
in its payload to the CSR offset + CameraCommandAddress. The following 
write response from the camera to the PC can be ignored or can be 
checked for success of the transaction.

A "response telegram" is probably sent by the camera to the CSR space of 
the PC. The camera sends a write request which contains the "response 
telegram" in its payload to the CSR offset + MasterResponseAddress to 
the PC. The PC's FireWire driver has to wait for any requests to that 
address and pass it through to the responsible software. Libraw1394 
contains the _arm_ functions for that. (ARM = Address Range Mapping.) 
These functions are used to map CSR adresses to local memory buffers and 
to attach handlers to ARM buffers.

But I am not sure if this is really what your spec means. It coud also 
be that the "response telegram" is put into the camera's memory. The PC 
had to fetch it with a read request, directed to CSR offset + 
MasterResponseAddress at the camera. The camera would then put the 
telegram into the payload of its read response. However I doubt it 
because 1. the PC had to guess when the telegram might be available and 
2. it is called MasterResponseAddress, not CameraResponseAddress.

Is this an entirely proprietary protocol? Or is it AV/C or IIDC?

> Furthermore, what is a physical packet write? I have tried doing a
> physical one and it sends the information....I don't get a response
> but at least the write is successful.

PHY packets are special packets that are used to send information about 
the local PHY or to configure other PHYs. (PHY = Physical bus access 
interface.) PHY packets are therefore not useful to other protocols than 
basic IEEE 1394 bus management.

> Also I have just checked the dmessage and it seems that whenever the
> camera is on and I run the testlibraw program I get the following
> message:
> 
> ieee1394: hpsb_update_config_rom() is deprecated
> ieee1394: Failed to generate Configuration ROM image for host 0

I cannot comment on this one.
-- 
Stefan Richter
-=====-=-=-= =--- -=-==
http://arcgraph.de/sr/



