Date: Thu, 5 Jun 2008 11:39:14 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
Message-ID: <20080605153914.GA26767@redhat.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Doh!  I forgot

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

and 
 ../../../firewire/firewire-2008-06-04/fw-card.c        |    1 
 ../../../firewire/firewire-2008-06-04/fw-cdev.c        |  933 ++++++++++++++++-
 ../../../firewire/firewire-2008-06-04/fw-device.c      |    1 
 ../../../firewire/firewire-2008-06-04/fw-device.h      |    3 
 ../../../firewire/firewire-2008-06-04/fw-transaction.c |   19 
 ../../../firewire/firewire-2008-06-04/fw-transaction.h |    4 
 firewire-cdev.h                                        |  168 +++
 8 files changed, 1110 insertions(+), 19 deletions(-)



