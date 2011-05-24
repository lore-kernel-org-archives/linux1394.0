MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <4ddbb5db.49c9e60a.09b7.ffffd418SMTPIN_ADDED@mx.google.com>
References: <4ddbb5db.49c9e60a.09b7.ffffd418SMTPIN_ADDED@mx.google.com>
Date: Tue, 24 May 2011 09:59:02 -0700
Message-ID: <BANLkTi=0iR79AS2j23exyo=7C8bDWPmehw@mail.gmail.com>
Subject: Re: libraw1394
From: Dan Dennedy <dan@dennedy.org>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: lorenzogrespan@users.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

On Tue, May 24, 2011 at 6:42 AM,  <lorenzogrespan@users.sourceforge.net> wrote:
> Dear ddennedy,
>
> my group and I are using a device called 'SENSABLE PHANTOM
> OMNI': it is a force-feedback firewire device that used to
> work under linux.
> The software that comes with the device (no source code!)
> requires the kernel module raw1394, which as you certainly
> know has recently been removed.
> So we're stuck, but we haven't given up. in fact, I was
> thinking about writing a wrapper library to be used via
> LD_PRELOAD to redirect their calls to the raw device through
> libraw1394.
> Does this make sense to you?
> Would you be so kind to suggest an alternative way to bypass
> the use of raw1394 altogether?

There is a new kernel interface. I do not know much about it, but
probably the software for this device should be updated to use it. I
realize that the company might not be interested. If the company is
not cooperative, maybe you can observe how it is using raw1394 and
decipher its protocol to make your own software. Alas, I have not been
involved with Firewire much in the past few years. Maybe the mailing
list can offer some suggestions.

> Thanking you for any help,
>
> my very best regards
>
> Lorenzo Grespan
>
> --
> This message has been sent to you, a registered SourceForge.net user,
> by another site user, through the SourceForge.net site. =A0This message
> has been delivered to your SourceForge.net mail alias. =A0You may reply
> to this message using the "Reply" feature of your email client, or
> using the messaging facility of SourceForge.net at:
> https://sourceforge.net/sendmessage.php?touser=3D2680827
>
>



--=20
+-DRD-+



