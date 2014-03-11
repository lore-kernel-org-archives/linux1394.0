MIME-Version: 1.0
Date: Tue, 11 Mar 2014 14:07:37 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
In-Reply-To: <531EF4D4.5020607@hurleysoftware.com>
References: "\"\\\"\\\\\\\"<d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>\\\"	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>\\\"	<530369E3.1020408@hurleysoftware.com>	<2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>	<531E579C.6080506@hurleysoftware.com>"
	<86e312110fc6c885e7139838bd874d5b@gatzka.org>"
	<531EF4D4.5020607@hurleysoftware.com>
Message-ID: <51128025041242c84e73ed65c47f2a71@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net


> It doesn't matter that the PCI write to ConfigROMmap finally happened
> inside the other spinlocked section because the config rom update 
> initiated
> by ohci_set_config_rom() will not and should not be handled by the 
> current
> bus_reset_work. The next bus_reset_work is what should be handling the
> new config rom fixups. That's what PATCH 2/2 addresses.

O.k., agreed.

Regards,

Stephan



