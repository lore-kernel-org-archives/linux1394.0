From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 0/4] snd-firewire-lib: add handling AMDTP receive stream
Date: Sun, 28 Apr 2013 14:02:10 +0900
Message-Id: <1367125334-446-1-git-send-email-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: clemens@ladisch.de, tiwai@suse.de, perex@perex.cz
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

Current implementation of snd-firewire-lib can handle only AMDTP transmit
stream with PCM. This series of patch enable it to handle both AMDTP receive
and transmit stream with PCM according to IEC 61883-6.

I develop with Echo Audio's Fireworks (AudioFirePre8). Unfortunately it's not
fully compliant to IEC 61883-6. The last patch includes some work arounds for
Fireworks. The snd-fireworks is still under development and not prepared for
commit.


Takashi Sakamoto (4):
  Rename functions, structure and member name for AMDTP
  Add macros for fixed value related to AMDTP
  Add "direction" member to amdtp_stream structure for AMDTP
  Add handling AMDTP receive stream

 sound/firewire/amdtp.c    |  422 ++++++++++++++++++++++++++++++++++++---------
 sound/firewire/amdtp.h    |   64 +++----
 sound/firewire/speakers.c |   33 ++--
 3 files changed, 393 insertions(+), 126 deletions(-)

-- 
1.7.10.4




