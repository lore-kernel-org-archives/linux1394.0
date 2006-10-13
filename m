Date: Fri, 13 Oct 2006 11:31:54 +0200
From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
Message-ID: <20061013093154.229250@gmx.net>
MIME-Version: 1.0
Subject: HOWTO implement 800mb iso support ?
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

is 800mbit currently supported for isochronous receiving/sending ?
(AFAIK it isn't, please correct me if I'm wrong).
At 800 mbit the packets can be bigger than 4KB. I remember vaguely that the 4 Kb correspond to the page size.

I might have some time in the next weeks to work on this.
So, can somebody give me some pointers what needs to be done to implement 800mbit iso support in the drivers ?
For instance which files are affected, which problems are to expect etc.

Thanks for any pointers 
Alex

-- 
GMX DSL-Flatrate 0,- Euro* - Überall, wo DSL verfügbar ist!
NEU: Jetzt bis zu 16.000 kBit/s! http://www.gmx.net/de/go/dsl



