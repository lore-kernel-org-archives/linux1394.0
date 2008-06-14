Message-ID: <20080614034848.12335.qmail@stuge.se>
Date: Sat, 14 Jun 2008 05:48:48 +0200
From: Peter Stuge <peter@stuge.se>
Subject: DV mixer
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am considering constructing a DV mixer.

I had a nice chat with Stefan on IRC earlier but still want to run
the idea by this list to maybe get some more input.


DV input from some cameras -> mixing stage -> output

Initially I'd like output to be DVI, so I guess Xv or possibly
framebuffer. Later there is definately a use for 1394 out too,
I expect that to be a lot simpler than local graphics out.

I'll either have only one CPU and connect all cameras to that
(longer 1394 cables) or I'll have one small CPU board per camera
and distribute video to the mixer over ethernet.

I imagine using libiec61883+libraw1394 to read frames from cameras on
whatever CPU it is connected to.


Some questions:

What kind of CPU power do you think is needed to mix two DV sources
with an alpha effect and then display output on local graphics
hardware?

How bursty is libiec61883 frame data? Is the max size of one frame
720x576x4? Stefan mentioned that compression is used.

What format is libiec61883 frame data in, and how is it best
processed/displayed on local graphics hardware?

For now, SD PAL is fine. But obviously HD is the future, so what
should I keep in mind to prepare some upwards compatibility?

Might it even be so that input and mixer are automatically upwards
compatible thanks to libiec61883, and only the output block needs
special cases for different frame types?


I would like to keep delays to a minimum in this application, so
I want to minimize all processing.

I've understood that juju should work for this, and maybe even be
the prefered stack, as long as I stay away from VIA HCs.

I am quite comfortable rolling my own packages for everything.

Can anyone provide any hints or tips regarding HC hardware that may
be relevant?


I really appreciate any and all comments you may have! :)

Thanks for watching.


//Peter



