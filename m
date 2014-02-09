Date: Sun, 9 Feb 2014 22:12:28 +1030
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: Echo Fireworks control protocol (was Re: Sample program for
	hwdep interface)
Message-ID: <20140209114228.GB15049@marvin.atrad.com.au>
References: <1387545269-3875-1-git-send-email-o-takashi@sakamocchi.jp>
	<52B45837.2080804@sakamocchi.jp>
	<20131221101123.GA17855@marvin.atrad.com.au>
	<52C93F8B.1010701@sakamocchi.jp> <20140112142230.4aacdc9e@stein>
	<52D2B41B.7090505@sakamocchi.jp> <20140202145850.1f8684b3@stein>
	<52F62FA0.6040809@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <52F62FA0.6040809@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: alsa-devel@alsa-project.org, jwoithe@just42.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, ffado-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net

On Sat, Feb 08, 2014 at 10:22:40PM +0900, Takashi Sakamoto wrote:
> >I understood from Clemens' comments that ... the mixer applications are
> >supposed to use firewire-cdev for all their other dealings with the audio
> >devices.  (Clemens and Jonathan, correct me if I misunderstood or if I
> >forgot other control and status I/O that is only possible with direct
> >cooperation by the ALSA driver.)
> 
> I don't know his future plan. But according to his advices, my
> current work is to focus on streaming driver. Currently the
> functionality to control device's internal mixer should be
> implemented in user-land application, not in ALSA drivers.

As per an earlier followup, the current intention is indeed to keep the
mixer control in userspace.

jonathan



