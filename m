References: <94aa86f3-5257-402a-a094-f58fccdeb846@email.android.com>
In-Reply-To: <94aa86f3-5257-402a-a094-f58fccdeb846@email.android.com>
MIME-Version: 1.0
Subject: Re: [alsa-devel] Help requested: new HSS1394 MIDI back-end
From: Clemens Ladisch <clemens@ladisch.de>
Date: Wed, 30 May 2012 06:51:52 +0200
Message-ID: <38538c62-f01e-4743-be92-aea79d61085e@email.android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Sean M. Pappalardo - D.J. Pegasus" <spappalardo@mixxx.org>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

Sean M. Pappalardo - D.J. Pegasus wrote:
>It works perfectly with the SCS.1m!! The .1d works, but some of=20
>the non-standard data it sends appears to be getting corrupted. In=20
>particular, the device sends four-byte platter messages that start with
>0xF9 and the remaining three can range from 0x00 to 0xFF.

This is not MIDI. Into what MIDI messages should
the driver convert this?
Is this documented anywhere?


Regards,
Clemens





