Message-ID: <4AA22FF3.8070402@s5r6.in-berlin.de>
Date: Sat, 05 Sep 2009 11:31:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Ooops with 2.6.31-rc7
References: <4AA119A5.9000105@cam.ac.uk>
	<tkrat.c6382d44c1c0be7c@s5r6.in-berlin.de>
	<4AA144D1.7030109@cam.ac.uk>
	<tkrat.c508979b9af656c0@s5r6.in-berlin.de>
	<4AA22D7D.2050705@s5r6.in-berlin.de>
In-Reply-To: <4AA22D7D.2050705@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>> Curse.  Coriander works nice here on an AMD x86-64 box, but only
>> segfaults on a recently installed Intel x86-32 box
> 
> gdb points at the dc1394_camera_get_linux_port() issue which was brought 
> up by somebody else on another mailinglist.  (Testing on a kernel with a 
> fix for the oops.)
> 
>> with same program/ library/ kernel versions.
> 
> Strange.  Once again x86-64 seems to work out of dumb luck.

Or it's because there is 1 "port" in the x86-32 box and 3 to 4 "ports" 
in the x86-64 box.
-- 
Stefan Richter
-=====-==--= =--= --=-=
http://arcgraph.de/sr/



