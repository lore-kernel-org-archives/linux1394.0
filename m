Date: Tue, 8 Feb 2011 22:10:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/2] ALSA: add LaCie Firewire Speakers/Griffin FireWave
	surround driver
Message-ID: <20110208221052.1c9faa9f@stein>
In-Reply-To: <4D5146FC.7050708@ladisch.de>
References: <4D46933D.5050609@ladisch.de> <4D4FB7C8.7090501@ladisch.de>
	<4D4FB7F6.8000801@ladisch.de> <20110207154025.13fdeba3@stein>
	<20110207225604.3fe43920@stein> <4D5146FC.7050708@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On Feb 08 Clemens Ladisch wrote:
> Stefan Richter wrote:
> > Next test:  Plugged the Speakers in, unloaded snd_hda_intel, loaded
> > firewire-ohci, snd_firewire_speakers now gets bound to devie right away.
> > Started xine and played a file.  No complaint.  (Hmm, I wonder whether I
> > had an operator error in my earlier session with FireWave.)  There is t=
he
> > same problem as in the first KDE4 control panel test:  Playback starts
> > with an Autechre remix during the first few seconds. ;-)

I cannot reproduce the noise (clicks) at the start.  But clicks or pops
during playback are fully reproducible with the FireWave.  I am not 100%
sure but I think the Speakers are not affected.

These clicks or pops occur at a fast rate whenever there is a louder
passage in the sound stream.  The pitch and rate of clicks or pops
apparently depends on the spectrum of of the sound stream.  They happen
alongside the normal expected sound.

> If it is the same with both devices, the problem is probably not a wrong
> number of channels.
>=20
> Choppy sound could indicate a wrong sample rate.  Jay used speaker-test,
> which uses 48 kHz by default, but most music files are 44.1 kHz, so it
> looks as if switching the sample rate does not work correctly.
>=20
> > Alas the missing mixer makes the whole affair not quite usable yet:  The
> > LaCie FireWire Speakers are very loud; too loud for the desk or living
> > room.  On OS X, I had their volume pulled down to the lowest mark.
>=20
> Attached are .conf files that enable software volume emulation for
> devices "default", "front", "surround40", and "surround51", but not "hw".
> Put them into /usr/share/alsa/cards/ (or wherever your distribution puts
> them).

This works indeed... most of the time.  Eventually (after device replugs
or driver reloading), somehow this software mixer/ volume control was not
found anymore.  It was back again in a later session.

But I learned that Audacious has an option to add such a software mixer/
volume control itself.

The effect of either way of volume control on the Speakers is that they
become usable (as far as desktop speakers can be considered usable).

The effect on the FireWave is that above mentioned clicks or pops are
avoided if the volume is turned down far enough.  However, at this state
the right channel puts out a high-frequency tone, close to what I suspect
is the upper frequency of the hearing capability of a well-maintained ear.
The left channel doesn't do that.

Furthermore, the muffled sound that the C/S port (the S channel) puts out
under OS X by Apple's stock driver=C2=B9 does not occur under Linux.

=C2=B9) as if it was driven as a 2.1 system, but it is probably just accide=
ntal
because it is too quiet and there are occasional pops on this channel
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D --=3D- -=3D---
http://arcgraph.de/sr/



