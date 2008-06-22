Message-ID: <27dd34e60806221050i3bd33ab3td8fef219e01ca4a1@mail.gmail.com>
Date: Sun, 22 Jun 2008 10:50:49 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: first shot at unified libraw1394
In-Reply-To: <485D18BF.3060409@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<tkrat.1b52f3723bc94593@s5r6.in-berlin.de>
	<48559F10.3090700@s5r6.in-berlin.de>
	<27dd34e60806151805j2942e4d0i80285b311b1e863d@mail.gmail.com>
	<485D18BF.3060409@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, Jun 21, 2008 at 8:05 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>> Libtool subtracts age from major to create a symbolic link named
>> libraw1394.so.8 against which applications are typically linked. In
>> this case, most apps will not need to be rebuilt. However, there can
>> be something using the old iso api that will break without rebuild and
>> it will not be obivous why. I have not yet decided if the age should
>> be wound back to 0. What do you think?
>
> I.e. libraw1394.so.8.2.0 has the old symbols and libraw1394.so.8.3.0 lacks
> them.  If the symlink is diverted from the former to the latter, binaries
> linked against libraw1394.so.8 will throw an error like
>
> $ foo: symbol lookup error: foo: undefined symbol: raw1394_iso_rcv
>
> to stderr and quit.  I suppose the message may even be localized.  Is this
> error too obscure?  Of course stderr may be hidden to the user if he runs a
> GUI application.

I have decided that incrementing the age instead of resetting has been
convenient for us doing our testing; however, for release, to be
correct, I should set it to zero.

-- 
+-DRD-+



