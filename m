From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 10935] fw-ohci: ALi M52xx unsupported
Date: Sun, 28 Dec 2014 20:23:39 +0000
Message-ID: <bug-10935-52301-5rnGDnOXYb@https.bugzilla.kernel.org/>
In-Reply-To: <bug-10935-52301@https.bugzilla.kernel.org/>
References: <bug-10935-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=10935

Andreas Mohr <andi@lisas.de> changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |andi@lisas.de

--- Comment #16 from Andreas Mohr <andi@lisas.de> ---
"Re: [PATCH 4/4] PCI: quirk Atheros AR93xx to avoid bus reset"
https://lkml.org/lkml/2014/12/26/30
(and especially the discussion at the link within the patch)
may very well be able to shed some hope on this seemingly "lost" case, which
seems to be very related to "bus reset" stuff (mentioned several times above!),
especially since http://www.spinics.net/lists/linux-pci/msg35902.html
also contains these very relevant lines:

"When doing the echo 1 > reset, the shell doesn't come
back again and the blinking of the cursor gets immediately slower.
Getting slower means: it takes some more time until it is on / off again
again. This way, it "blinks" another not exceeding 2 times until it's
finally dead.
It looks like the machine would have suddenly extremely high load (there
are 8 cores!) - but this seems to be not true, because the cpu fan stays
silent - the rpm isn't changed at all.


- Most of the time, I'm doing tests which fail, I'm having problems
after the hang with USB (it's the Etron device). Problem means: initrd
isn't able to communicate with the device (but bios and grub2 didn't had
any problem, because keyboard worked fine, which is connected via USB
3). At this point, it is necessary to disconnect the mains completely
and wait half a minute until the problem disappears.

Seldom, I too had this problem even on bios stage: the keyboard couldn't
be seen even by the bios any more.


- Sometimes (really seldom - now happened about 3 times), it gets
extremely hard to return to normal operation after that hang. This
means: Since a few weeks, I'm running kernel 3.12.28-3-desktop out of
the box (= as provided by openSUSE). Sometimes now, I got (apparently)
the same problems (= PCIe passthrough hangs the complete machine) w/
3.12.28 as I'm having with stock >= 3.14 after testing. It's even
useless then to reconnect the mains (I experienced this 2 times in
series after one hang yesterday). At this point, I have to run kernel
3.10.x (which runs pretty fine as usual) and only after that, 3.12 works
again as expected (as appeared once yesterday while tests w/ disabled
USB 3 devices via bios).


- I think there is a relationship between how long the hang is active
and the consecutive problems coming up. If the hang is immediately (max
about 1s) reset w/ the reset knob, it is possible, that there is no USB
problem after reboot and the machine works completely fine with 3.12.x
again.


Conclusion (from my point of view):
The broken reset seems to do something really _extreme ugly_ w/ the
hardware, which has the potential to break the hardware "lasting" or the
consecutive software isn't able at all to correctly reconfigure the
system again - even after reconnecting the mains.
Fortunately I'm having an old kernel version (3.10.x), which seems to be
able to "repair" the hardware again. But I have to emphasis that the
situation is really highly questionable and I'm meanwhile fearing to
break my board finally, which is working really _extremely_ stable
besides that."


Since on my existing hardware combo I had ugly hardware effects very similar to
what Stefan notes above and what this link describes, too, I took a note to
possibly revisit this case, but no promises...

-- 
You are receiving this mail because:
You are watching the assignee of the bug.



