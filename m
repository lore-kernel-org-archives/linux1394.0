Message-ID: <4790A441.7050401@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 14:06:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Implementing a SBP2 device on Linux
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
	<4790A1A3.3060900@s5r6.in-berlin.de>
In-Reply-To: <4790A1A3.3060900@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> John Bowen wrote:
>> What did you use for your disk image in endpoint.conf?  Does it really
>> need an image or can I create say a 1GB file that is all zeros and let
>> the target set up the partitions and format it?
> 
> I don't remember.  I will have a look whether I still got the
> configuration somewhere.  My guess is that you only need a file of the
> desired size; the initiator can then deal with it (e.g. could partition
> and format it).

PS:
"target" == the serving device, e.g. a Linux PC running Endpoint, or a
FireWire drive enclosure with bridge board and HDD

"initiator" == the PC doing requests, e.g. a PC running Windows or Linux
or Mac OS or BSD, which e.g. is mounting filesystems which are located
on partitions on the target.

(Also have a look at SAM-4 i.e. SCSI Architecture Model --- at least at
the first few illustrations in there --- to learn about a few terms that
are used in SCSI land.  AFAIR the SBP-2 spec was written when SAM-2 was
still new, therefore the mapping between SBP-2 concepts and SAM-4
concepts is not always obvious.)

Since targets like HDDs are block oriented devices, they don't know of
and don't care about objects like partitions and filesystems.  These
targets simply expose a bunch of blocks to initiators.
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



