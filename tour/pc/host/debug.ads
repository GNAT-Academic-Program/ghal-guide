with Debug_Generic;
with Terminal;
package Debug is new Debug_Generic (Driver_Write => Terminal);
