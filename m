Message-ID: <4FC3929F.4050304@ladisch.de>
Date: Mon, 28 May 2012 16:58:39 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [alsa-devel] Help requested: new HSS1394 MIDI back-end
References: <4FBFE0D5.8030501@mixxx.org> <4FC23123.8000702@ladisch.de>
	<4FC295AD.1030901@mixxx.org>
In-Reply-To: <4FC295AD.1030901@mixxx.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Sean M. Pappalardo - D.J. Pegasus" <spappalardo@mixxx.org>
Cc: alsa-devel@alsa-project.org, linux1394-devel@lists.sourceforge.net

Sean M. Pappalardo - D.J. Pegasus wrote:
> I just updated my kernel and tried it with the SCS.1m but unfortunately it reports an error:
>
> firewire_core: created device fw1: GUID 0012600000000000, S400
> snd_scs1x fw1.0: transaction failed: type error

This is from a snd_fw_transaction call, either the ping or the address
setting.

Please check if these commands work:

	firewire-request /dev/fwX read c007dedadada 4
	firewire-request /dev/fwX write c007dedadada f100123456789abc

In theory, you should be able to write MIDI commands by prefixing them
with 00, like this for a note-on:
	firewire-request /dev/fwX write c007dedadada 00912345

> Turning on the SCS.1d then yields:
> firewire_core: created device fw2: GUID 0012600100000000, S400

FFADO had only the 1m's ID, so the driver does not yet know about the 1d.


Regards,
Clemens



