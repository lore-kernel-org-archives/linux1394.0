Date: Tue, 13 May 2014 19:43:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC][PATCH 00/15 v4] OXFW driver, a succesor to firewire-speakers
Message-ID: <20140513194302.128783a7@kant>
In-Reply-To: <1399991272-5807-1-git-send-email-o-takashi@sakamocchi.jp>
References: <1399991272-5807-1-git-send-email-o-takashi@sakamocchi.jp>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: fenlason@redhat.com, alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On May 13 Takashi Sakamoto wrote:
> If you have Griffin FireWave, I would strongly request to test.
> Please see 'An issue for FireWave' in this message.
[...]

I will try to test your patches with my FireWave sometime soon, but I will
be traveling or at work for the entire rest of this week.

Note, current mainline snd-firewire-speakers does _not_ support FireWave
properly.  On one of the stereo channels, snd-firewire-speakers generates
a high background hiss.  Could be that Jay Fenlason had a solution for
this which hadn't made it into the mainline still.  Was it something
about signedness of the PCM data? 
-- 
Stefan Richter
-=====-====- -=-= -==-=
http://arcgraph.de/sr/



