Message-ID: <20040303080135.8337.qmail@web60305.mail.yahoo.com>
From: Girish Wadhwani <gwadh@yahoo.com>
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
In-Reply-To: <1078192759.2799.4.camel@marksmusic.myvnc.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  3 00:15:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <markknecht@comcast.net>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

> There are a number of USB MIDI devices that are the
> same way. For those
> devices one strategy was to get the Windows driver
> which had a firmware
> file, and then load that under Linux. There was a
> loader for doing this
> with USB.
> 
Do you mean something like the NDIS wrapper? 

If we get lucky, maybe the firmware is a separate file
on Windows. We could just use the file directly and
send it to the device. I tried searching a little on a
Windows machine on which the driver was installed but
I am not familiar enough Windows. 

Another option I was considering was to obtain the
firmware through sniffing and then using that.  

-Girish 


__________________________________
Do you Yahoo!?
Yahoo! Search - Find what you’re looking for faster
http://search.yahoo.com



