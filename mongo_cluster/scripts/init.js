try {
  rs.status();
} catch (error) {
  if (error.codeName !== "NotYetInitialized") throw error;
  const result = rs.initiate({
    _id: "rs",
    members: [
      { _id: 0, host: "mongo1:27017", priority: 2 },
      { _id: 1, host: "mongo2:27017" },
      { _id: 2, host: "mongo3:27017" },
    ],
  });
  if (!result.ok) throw new Error(result.errmsg);
}
