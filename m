In-Reply-To: <53279837.9000100@sakamocchi.jp>
References: <5326B651.4070309@sakamocchi.jp> <20140317150049.746e82e1@stein>
	<53279837.9000100@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
From: Clemens Ladisch <clemens@ladisch.de>
Date: Tue, 18 Mar 2014 06:52:50 +0100
Message-ID: <89d82d32-87b4-418f-8d93-64821939270c@email.android.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Takashi Sakamoto wrote:
>> Does this bus reset, which unjams the device, also cause a change of
>> bus topology?  In other words, is the root node after the reset
>> different from the one before the reset?
>
>I don't know exactly. Could I request you to show the way to check it?

The root node is node 0; the order in the output of lsfirewirephy would cha=
nge.


Regards,
Clemens





