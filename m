Message-ID: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
Date: Thu, 14 May 2009 06:45:03 +0100
From: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
MIME-Version: 1.0
Subject: Re:Re: Get number of iso context
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


Is this correct?  So far I thought 61883-6 units had Unit_SW_Version 
0x010001 like any other AV/C units, and then whatever subunit types.

Unit_SW_Version 0x300 is to identify the device for the Open Generic 
Transporter specification that it's important to manage mlan  devices. 
MLan devices are based on 61883-6 protocol for data transfer, but the 
management it's different, the specification states 0x300 as a 
requirement to identify the device as a mlan device for the driver.

Mircea, yes we can work together. I will not be at full time coding, but 
we can work.

What I need is to allocate on alsa driver the number of streams based of 
number of isochronous channels.




