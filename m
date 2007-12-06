Date: Thu, 6 Dec 2007 12:28:20 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: bandwidth (de-)allocation in driver ?
Message-ID: <20071206112820.GA15057@ingate.macqel>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I loosely follow the list, and I am really interested by the new "Juju" driver.

I would like to know if the Juju driver is aware of the bandwidth allocation
for e.g. dc1394 cameras, so that for processes that for any reason would not
release the bandwidth they allocated, the driver could do that himself,
juste like Linux does for everything else : memory, sockets, file
descriptors etc. are freed when a process dies.

If not, would that be doable or is there any reason preventing that ?

Philippe

PS: What does "juju" means ?

-- 
Philippe De Muyter  phdm at macqel dot be  Tel +32 27029044
Macq Electronique SA  rue de l'Aeronef 2  B-1140 Bruxelles  Fax +32 27029077



