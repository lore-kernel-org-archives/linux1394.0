Message-ID: <3DB9C0C9.4080700@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Digital Audio (alsa) over 1394
References: <000201c27c6d$ef626e00$b50aa8c0@mknecht>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 15:09:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: "Linux-1394-Users (E-mail)" <linux1394-user@lists.sourceforge.net>, "Linux-1394-X-Dev (E-mail)" <linux1394-devel@lists.sourceforge.net>

Mark Knecht wrote:
>    Has anyone seen, heard, done or tried anything to do with delivering alsa
> type audio over 1394 yet?
> 
>    Just thinking of how to solve an interesting problem.

Kristian Hogsberg posted some code to transmit audio data over IEEE 1394 
compliant with IEC61883-6 a while ago. It should be possible to stream a 
wav or mp3 file from your PC and listen to it eg. on a Sony LISSA. I did 
not yet test this (but probably will within the next few weeks).

And I have here the opposite: A tool that listens to an isochronous 
channel (using libraw1394) and feeds the (IEC81883-6 compliant) data 
into the sound card. So I can listen to the radio program my Sony LISSA 
is receiving (or the CD LISSA is playing) on my PC. I will announce that 
tool on the linux1394-devel-list within the next few weeks (some cleanup 
is still missing). But it does not use alsa, it uses oss (because alsa 
is not part of Linux 2.4; therefore I still prefer using oss).

Manfred




