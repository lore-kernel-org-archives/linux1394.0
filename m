From: Dan Maas <dmaas@maasdigital.com>
Subject: ieee1394.o module exports
Message-ID: <20021028203645.A22315@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 17:37:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bcollins@debian.org

Is there any particular reason all exported symbols in ieee1394.o are
listed in ieee1394_core.c rather than the individual .c files?
Just noticed this as I started merging...

Dan



