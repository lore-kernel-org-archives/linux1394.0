Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <20040301225323.12070.qmail@web60301.mail.yahoo.com>
References: <20040301225323.12070.qmail@web60301.mail.yahoo.com>
Message-Id: <1078192759.2799.4.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 18:12:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Girish Wadhwani <gwadh@yahoo.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-03-01 at 14:53, Girish Wadhwani wrote:
> <SNIP> A problem I have run into is 
> that the device needs firmware which is downloaded to
> it by the Windows 
> drivers.
> 
There are a number of USB MIDI devices that are the same way. For those
devices one strategy was to get the Windows driver which had a firmware
file, and then load that under Linux. There was a loader for doing this
with USB.

Maybe we need to think up something similar for 1394...

- Mark




