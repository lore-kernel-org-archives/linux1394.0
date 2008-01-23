Subject: Re: firewire_sbp2 not logging out on module reload
From: Sean Bruno <sean.bruno@dsl-only.net>
In-Reply-To: <1201054840.3221.8.camel@home-desk>
References: <1201054840.3221.8.camel@home-desk>
Date: Tue, 22 Jan 2008 18:45:18 -0800
Message-Id: <1201056318.3221.17.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


On Tue, 2008-01-22 at 18:20 -0800, Sean Bruno wrote:
> I'm doing some target development and I have noted that under Fedora's
> 2.6.23.9-85.fc8, I'm not seeing a logout message from the initiator on
> module unload(rmmod firewire_sbp2).
> 
> I would think that a module unload is a good case to send a logout, but
> what do you folks think?
> 
> Sean

Ah, I see what's going on.  "rmmod firewire_sbp2" _IS_ sending a logout
and behaving properly.

When I "rmmod firewire_ohci" I don't get a logout from firewire_sbp2.

But, this shouldn't happen(at least I thought).  firewire_sbp2 properly
detects my sbp2 disk device as in use, but firewire_ohci doesn't see
that it is in use and just unloads.  Ewwww.  

So, I connect my sbp2 target, and it is detected.  Then I "rmmod
firewire_ohci" and I don't see a logout.  In this case I also get some
weirdness where a bunch of carriage returns appear in my console.
Weird.

Sean




