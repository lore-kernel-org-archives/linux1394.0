From: "Mark Knecht" <mknecht@controlnet.com>
Subject: Jack Audio/MIDI/mLAN stuff - conversations here?
Message-ID: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 11:44:02 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>
Cc: Steve Harris <S.W.Harris@ecs.soton.ac.uk>, Bob Ham <rah@bash.sh>

Hi,
   I made the suggestion this morning on the Jack-developers list that the
1394 part of our conversations for Jack over 1394 actually take place on
this list. I think that's appropriate, but if you all think they should
happen somewhere else, please let me know where would be more appropriate.

   In that arena, I think the main issues at hand right now might be:

1) Using the OHCI controller to generate and audio clock for Jack and Alsa
when the machine has no sound card. (Cycle Sync interrupt? Something else?
What facilities do we have available today?)

2) 61883 related stuff - what exists and what needs to be developed to
generate, transmit and receive 61883 type packets? I think that Manfred's
work does reception only. Is this correct?

3) Connection management - most all of these protocols seem to use the PCR
concepts, which I do not understand well at all. Are the right folks, or at
least interested folks, here? I think so, but just checking.

Thanks,
Mark





