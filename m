Message-ID: <438CCBAE.2010207@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Dropped ISO Packets
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca> <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca> <438CB8E8.7080105@s5r6.in-berlin.de> <438CC297.1080009@s5r6.in-berlin.de> <7D9968E4-CF14-45CF-89F1-1847EFF21AB8@cs.yorku.ca>
In-Reply-To: <7D9968E4-CF14-45CF-89F1-1847EFF21AB8@cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 13:46:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Andrew Hogue wrote:
> Hi Stefan,
>> PS: Maybe it is not an issue of latency of interrupt handlers but  of 
>> IO latency
> 
> At first, thats what I thought it was.  However I tested it without  
> saving any images to the harddisk.  Basically, I'm just streaming the  
> iso packets (images from 2 cameras)
> over the firewire bus and immediately displaying them.  At some  point, 
> usually a minute or so into it, the display freezes and I get  the 
> ieee1394: dropped iso packets  message in dmesg.
> 
> I changed the size of the iso transmit packet in raw1394.c but it had  
> the same problem.  Do you know if there is a special reason why it is  
> currently set to 4 MB?

I cannot help there; I am not at all familiar with the iso driver 
infrastructure and libs and how to make best use of them.

> I've almost isolated the problem to the interrupt issue.... my  program 
> works flawlessly on a different linux box even when saving to  the hard 
> disk, and the only thing different in the setup is that they  use 
> different motherboards an actual ohci card as opposed to the  onboard 
> one in my problem pc, different chipset, graphics card etc...  but the 
> interrupts are not shared at all...
> 
> I know there are a lot of variables.... :)

Did you try kernels with and without ACPI support?

If nothing turns up how to change interrupt assignments and if you 
absolutely need the other drivers wich share the interrupt, try to work 
with the respective driver maintainers. Maybe you are really lucky and 
there is something easy & obvious to be optimized in their interrupt 
handlers for lower latency.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



