Subject: Re: latest svn commits fail quick on test program
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <163ec726baf19bf0145f7b7b2d9558b3@key.net>
References: <163ec726baf19bf0145f7b7b2d9558b3@key.net>
Message-Id: <1119921026.19799.43.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 27 18:20:22 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2005-06-27 at 16:45 -0700, Travis Griggs wrote:
> A week or so ago, I ginned up this stress test program that I was using 
> to try and identify the iso xmit hangs. It was working pretty well. 
> Somewhere in the update stream, something's gone south with it. The 
> source and makefile are attached.
> 
> ./lotsasend -5
> 
> will fail pretty quickly for me (tries to send data on channel 5).
> 
> I was running 2.6.11.12 with the svn driver from a couple back and 
> libraw1394 155 (with and without the patch Dan suggested).
> 
> Now, I'm using the latest of each, compiled against 2.6.12.1.

I still need to test some older revs to see what went wrong... It was
not even starting for me, but changing the prebuffer parameter (3rd)  of
the raw1394_iso_xmit_start() to 0 makes it work for me.





