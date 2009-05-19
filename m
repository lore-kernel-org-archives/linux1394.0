Message-ID: <4A12C91C.1060005@alunos.isel.ipl.pt>
Date: Tue, 19 May 2009 15:58:36 +0100
From: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
	<4A0ED065.80606@joow.be>	<4A11CF18.9080808@alunos.isel.ipl.pt>
	<4A11DDE7.7090708@joow.be> <4A128F62.3010704@alunos.isel.ipl.pt>
	<4A12A3F1.1090307@s5r6.in-berlin.de>
	<4A12A612.7060200@s5r6.in-berlin.de>
In-Reply-To: <4A12A612.7060200@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, pieterp@joow.be

Stefan Richter wrote:
> Stefan Richter wrote:
>> That would be the mid-term goal of the GSoC project --- exposing as 
>> many FireWire audio devices as we can reasonably support as an ALSA 
>> device, so that a lot of generic Linux/ Unix software can use them 
>> like other sound devices.
>
> [...as a more than nice-to-have side effect.  The (other) big reason 
> for the project would be to get reliable low-latency streaming I/O 
> with less effort on the developers' side and the administrators'/ 
> users' side.]
Yes that's is the main idea, because the kernel space alsa driver would 
be to develop is just the main procedure for register the device,  
because the rest would  be based on user space library libraw1394 and 
others from the new driver stack. Like I mentioned  before, I started 
this as a port of a prior work made by Shaun Bangay. For the case of 
mlan what would need is the OGT detect mlan  capable device and manage it.




