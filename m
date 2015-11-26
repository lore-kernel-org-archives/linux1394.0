Date: Thu, 26 Nov 2015 17:18:22 +0100
From: Philippe De Muyter <phdm@macqel.be>
Subject: gscanbus
Message-ID: <20151126161821.GA5483@frolo.macqel>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I currently use gscanbus (0.7.1 with 2 patches) with the old linux firewire
stack.  I must now have gscanbus working with the new firewire stack.

Is a newer version of gscanbus available which works with the new firewire
stack ?

I have tried gscanbus-0.8.0, but it fails with :

lcr@new:~> gscanbus 
Error while reading from IEEE1394: : Resource temporarily unavailable
something is wrong here
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Could not read topologyMap
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Resource temporarily unavailable
^C
lcr@new:~>

TIA

Philippe

-- 
Philippe De Muyter +32 2 6101532 Macq SA rue de l'Aeronef 2 B-1140 Bruxelles



