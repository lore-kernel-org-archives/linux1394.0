Date: Thu, 15 Mar 2007 15:47:12 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: video1394 timestamp problem
Message-ID: <20070315144712.GA22130@ingate.macqel.be>
References: <20070315101452.GA13594@ingate.macqel.be>
	<45F926BB.5030109@joow.be>
	<20070315115932.GA16955@ingate.macqel.be>
	<45F94A3D.7000304@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <45F94A3D.7000304@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On Thu, Mar 15, 2007 at 02:29:33PM +0100, Stefan Richter wrote:
> Philippe De Muyter wrote:
> > I agree with you, so the timestamp of my frame should be greater than the
> > time displayed in the frame.  Actually it is not always so.  The timestamp
> > of my frame is often BEFORE the time displayed.
> 
> Are video1394 and the display program obtaining time from different clocks?

I don't think so.  I see in drivers/ieee1394/video1394.c :

                /* set time of buffer */
                v.filltime = d->buffer_time[v.buffer];

and

                do_gettimeofday(&d->buffer_time[d->buffer_prg_assignment[i]]);

and my program is :

#include <sys/time.h>
#include <stdio.h>

main()
        {
        struct timeval tv;

        while (1)
                {
                gettimeofday(&tv, 0);
                printf("%06u\r", tv.tv_usec);
                }
        }

IIRC, gettimeofday is a system call, that is implemented in the kernel by
sys_gettimeofday, that in turn calls do_gettimeofday.  So it is the same clock
for both programs.

I think the real question is now : when does do_gettimeofday in video1394
run ? or Do we really get the good buffer_time for the frame ?

Philippe



