Subject: firewire_sbp2 not logging out on module reload
From: Sean Bruno <sean.bruno@dsl-only.net>
Date: Tue, 22 Jan 2008 18:20:40 -0800
Message-Id: <1201054840.3221.8.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm doing some target development and I have noted that under Fedora's
2.6.23.9-85.fc8, I'm not seeing a logout message from the initiator on
module unload(rmmod firewire_sbp2).

I would think that a module unload is a good case to send a logout, but
what do you folks think?

Sean




